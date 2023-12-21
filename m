From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run chown in fakeRootCommands in dockerTools.buildLayeredImage: invalid argument
Date: Thu, 21 Dec 2023 14:04:40 +0000
Message-ID: <275705.c1866317351@nixpkgs.nixlore.dev>
In-Reply-To: <275705@nixpkgs.nixlore.dev>
References: <275705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275705#issuecomment-1866317351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see here the chown becomes a no-op:

```
/tmp/funny-hawking-n9XKkE
% ls -la a
.rw-r--r-- joerg users 0 B now  a

/tmp/funny-hawking-n9XKkE
% , fakeroot chown 1001 a

/tmp/funny-hawking-n9XKkE
% ls -la a
.rw-r--r-- joerg users 0 B 14 seconds ago  a
```

If you would suggest to delete those chown commands, they do not have any effect. We replaced fakeroot and proot with just proot, since proot also can set the uid/gid to root and the combination was breaking things. You can still prepend fakeroot manually but except if you rely on third-party scripts to run without errors.
