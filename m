From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Fri, 20 Jun 2025 17:18:38 +0000
Message-ID: <418299.rc2159410520@nixpkgs.nixlore.dev>
In-Reply-To: <418299.r2946871389@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.r2946871389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2159410520
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-usage-monitor/package.nix b/pkgs/by-name/cl/claude-code-usage-monitor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/claude-code-usage-monitor
> +    cp ccusage_monitor.py $out/share/claude-code-usage-monitor/
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/claude-code-usage-monitor \
> +      --add-flags "$out/share/claude-code-usage-monitor/ccusage_monitor.py" \
> +      --prefix PATH : ${ccusage}/bin
> +  '';

Same here:
```suggestion
  installPhase = ''
  runHook preInstall
  
    mkdir -p $out/bin $out/share/claude-code-usage-monitor
    cp ccusage_monitor.py $out/share/claude-code-usage-monitor/
    makeWrapper ${pythonEnv}/bin/python $out/bin/claude-code-usage-monitor \
      --add-flags "$out/share/claude-code-usage-monitor/ccusage_monitor.py" \
      --prefix PATH : ${ccusage}/bin
      
    runHook postInstall
  '';
```
