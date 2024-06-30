From: "PabloMarcendo" <PabloMarcendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.deluge cannot produce(working) deluged / delugeweb systemd services
Date: Sun, 30 Jun 2024 11:14:55 +0000
Message-ID: <315217.c2198525922@nixpkgs.nixlore.dev>
In-Reply-To: <315217@nixpkgs.nixlore.dev>
References: <315217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315217#issuecomment-2198525922
X-GitHub-Login: PabloMarcendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Deluge documentation](https://dev.deluge-torrent.org/wiki/UserGuide/Authentication) says
>  There should always be a 'localclient' entry for use by the UIs running locally by your user.

It seems that if the auth file does not contain a 'localclient' entry, deluge will attempt to add it, but since files created with `builtins.toFile` are readonly, this fails. By manually adding the 'localclient' entry to the auth file, the deluge service works again.
```
      authFile = let deluge_auth_file = (builtins.toFile "auth" ''
      localclient:password321:10
      nixxy:password123:5
      ''); in deluge_auth_file;
```

[liamwb](https://github.com/liamwb)'s issue seems to be a different one.
