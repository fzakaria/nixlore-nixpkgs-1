From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Mon, 04 Mar 2024 08:17:44 +0000
Message-ID: <286360.c1975969857@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1975969857
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So in short, working as expected for a bind mount.

Yes, that is true.

But not working for what is needed, hence the fix was needed.

Because if you bind a `/proc/some_others_pid/mounts`, then that is not what you need which should be `/proc/self/mounts`. Note:

```
$ ll /proc/self
lrwxrwxrwx 1 root root 0 Mar  2 02:53 /proc/self -> 638913/
```

You should never mount to a specific file, since  by its design it should always be through `/proc/self`. See also:

```
$ trace-symlink /etc/mtab 
/etc/mtab
/etc/../proc/mounts
/etc/../proc/self/mounts
```

I may still not be able to write a longer analysis for why exactly it is broken for some. But the fact is, it  doesn't work for the end app without the fix.
