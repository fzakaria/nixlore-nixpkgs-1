From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: Fix white screen on launching jmeter gui
Date: Thu, 25 Jan 2024 09:09:45 +0000
Message-ID: <283713.rc1466057238@nixpkgs.nixlore.dev>
In-Reply-To: <283713.patch.0ddafe63ab98@nixpkgs.nixlore.dev>
References: <283713@nixpkgs.nixlore.dev> <283713.patch.0ddafe63ab98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283713#discussion_r1466057238
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jmeter/default.nix b/pkgs/applications/networking/jmeter/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
>  
>      wrapProgram $out/bin/jmeter --set JAVA_HOME "${jre}"
>      wrapProgram $out/bin/jmeter.sh --set JAVA_HOME "${jre}"
> +    wrapProgram $out/bin/jmeter --set _JAVA_AWT_WM_NONREPARENTING=1

```suggestion
    wrapProgram $out/bin/jmeter \
      --set JAVA_HOME "${jre}" \
      --set _JAVA_AWT_WM_NONREPARENTING=1
    wrapProgram $out/bin/jmeter.sh \
      --set JAVA_HOME "${jre}"
```
