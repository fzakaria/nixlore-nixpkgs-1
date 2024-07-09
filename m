From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 20:11:19 +0000
Message-ID: <325880.rc1671180791@nixpkgs.nixlore.dev>
In-Reply-To: <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671180791
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,55 @@
> [...]
> +        rules = lib.mkOption {
> +          description = ''
> +            udev rules for qgroundcontrol to access serial ports.
> +
> +            These are quite permissive and may not be suitable for systems with untrusted users.
> +            In that case, you may want to adjust these rules to only allow access to specific devices.
> +          '';
> +          type = lib.types.string;

`types.string` has been deprecated for a while now. I still mix them up myself every now and then :p 

```suggestion
          type = lib.types.str;
```
