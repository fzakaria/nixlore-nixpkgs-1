From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exam-monitor: init at 24044
Date: Sun, 28 Apr 2024 20:48:33 +0000
Message-ID: <291708.rc1582378149@nixpkgs.nixlore.dev>
In-Reply-To: <291708.patch.8dc1cadca9a0@nixpkgs.nixlore.dev>
References: <291708@nixpkgs.nixlore.dev> <291708.patch.8dc1cadca9a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291708#discussion_r1582378149
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exam-monitor/package.nix b/pkgs/by-name/ex/exam-monitor/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/java $out/bin
> +    cp $src $out/share/java/exam.jar
> +    makeWrapper ${jre}/bin/java $out/bin/exam-monitor \
> +      --add-flags "-Dhttp.agent=EM/ -Dapple.eawt.quitStrategy=CLOSE_ALL_WINDOWS -Xms64m -Xmx512m -jar $out/share/java/exam.jar SDU"
> +  '';
> +
> +  meta = with lib; {

please set `sourceProvenance`
