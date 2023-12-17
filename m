From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 17 Dec 2023 18:22:35 +0000
Message-ID: <273807.rc1429235130@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1428814298@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1428814298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1429235130
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,119 @@
> [...]
> +    unzip
> +    which
> +  ];
>  
> -  ## ugly, X should be made an option
>    configureFlags = [
>      "--sysconfdir=/etc"
>      "--localstatedir=/var"

Ah yeah, it uses /etc and /var/heimdal for these if unset. IIRC /var/heimdal is used for the KDC? Probably want to at least keep that one then so this doesn't break existing KDC setups (though, not sure there are any considering this package has been broken for a while :P).

Looking at the strings in the binaries, these are the relevant path refs I can find:

```
FILE:/var/heimdal/user/%{euid}/client.keytab
/var/heimdal
/var/heimdal/heimdal
/var/heimdal/kadmind.acl
/var/heimdal/m-key
```

With "--localstatedir=/var", the only difference seems to be that the first line is now

```
FILE:/var/user/%{euid}/client.keytab
```

Of course, that doesn't have to mean anything considering there can be more paths concated.

So it might be a good idea to change that regardless since at the very least /var/user is kind of a bad place to put stuff since you don't know what it belongs to at first glance.
