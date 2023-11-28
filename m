From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:41:55 +0000
Message-ID: <270475.rc1408069790@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.da91e4d75b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408069790
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -1677,7 +1710,7 @@ mapAttrs
>        testScript = ''
>          ${nodeName}.start()
>          ${concatStringsSep "\n" (map (line:
> -          if (builtins.substring 0 1 line == " " || builtins.substring 0 1 line == ")")
> +          if (line == "" || builtins.substring 0 1 line == "#"|| builtins.substring 0 1 line == " " || builtins.substring 0 1 line == ")")

This is starting to get long and diff unfriendly, let's give it some more space. I also extended the definition of empty line a bit, not sure if it's a good or bad change.

```suggestion
          if builtins.any (b: b) [
            (builtins.match "^[[:space:]]*$" line)
            (builtins.substring 0 1 line == "#")
            (builtins.substring 0 1 line == " ")
            (builtins.substring 0 1 line == ")")
          ]
```
