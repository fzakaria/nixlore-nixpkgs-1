From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki,promtail: 2.9.6 -> 3.0.0
Date: Wed, 10 Apr 2024 04:04:57 +0000
Message-ID: <302709.rc1558810032@nixpkgs.nixlore.dev>
In-Reply-To: <302709.patch.271fd55b7ecf@nixpkgs.nixlore.dev>
References: <302709@nixpkgs.nixlore.dev> <302709.patch.271fd55b7ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302709#discussion_r1558810032
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -38,9 +40,15 @@ buildGoModule rec {
>        --prefix LD_LIBRARY_PATH : "${lib.getLib systemd}/lib"
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) loki; };
> +  passthru.tests = {
> +    inherit (nixosTests) loki;
> +    version = testers.testVersion {
> +      command = "${grafana-loki}/bin/loki --version";

```suggestion
      command = "loki --version";
```

Does this work?
