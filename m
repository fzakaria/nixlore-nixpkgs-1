From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PAM Password quality] change password allowed using wrong credentials
Date: Wed, 03 Jul 2024 06:50:03 +0000
Message-ID: <287420.c2205221007@nixpkgs.nixlore.dev>
In-Reply-To: <287420@nixpkgs.nixlore.dev>
References: <287420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287420#issuecomment-2205221007
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I had another PAM rule that caused an override. Removing it would cause `passwd` to change passwords without the old password.

I think the line responsible is

```
password sufficient pam_unix.so nullok yescrypt # unix (order 10200)
```

in `/etc/pam.d/passwd`. Other distros have this set to `required`, but NixOS seems to be defaulting to `sufficient` since 19.05.
