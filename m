From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Tue, 19 Dec 2023 21:03:42 +0000
Message-ID: <275484.rc1431936578@nixpkgs.nixlore.dev>
In-Reply-To: <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev> <275484.patch.2fb0b52c5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#discussion_r1431936578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -44,6 +44,28 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> [...]
> +    locations."^~ /assets/" = {
> +      ...
> +      extraConfig = ''
> +        ...
> +        add_header Alt-Svc 'h3=":$server_port"; ma=86400';
> +      '';
> +    };
> +

```suggestion
    locations."/".extraConfig = ''
      add_header Alt-Svc 'h3=":$server_port"; ma=86400';
    '';

    locations."^~ /assets/".extraConfig = ''
      add_header Alt-Svc 'h3=":$server_port"; ma=86400';
    '';
```
we can condense this a bit
