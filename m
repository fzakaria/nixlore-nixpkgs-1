From: "sj14" <sj14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Traefik plugins do not work
Date: Sat, 27 Apr 2024 10:46:27 +0000
Message-ID: <265496.c2080449027@nixpkgs.nixlore.dev>
In-Reply-To: <265496@nixpkgs.nixlore.dev>
References: <265496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265496#issuecomment-2080449027
X-GitHub-Login: sj14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but I think the second last line is the important one (the plugin folder could not be created), was this line the same for you?
```
level=info msg="Configuration loaded from file: /nix/store/cqaiab4qgj8ihqxb2zw5a02hwfkn9ncp-config.toml"
level=error msg="Plugins are disabled because an error has occurred." error="unable to create plugins client: unable to create directory /plugins-storage/sources: mkdir plugins-storage: permission denied"
level=error msg="invalid middleware \"<PLUGIN>@file\" configuration: invalid middleware type or middleware does not exist" routerName=<ROUTER>@file entryPointName=http
```
I'm not yet sure about the full path, so we could create the directory manually as a workaround.
