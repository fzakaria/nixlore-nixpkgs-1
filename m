From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Mon, 03 Jun 2024 13:39:12 +0000
Message-ID: <316647.rc1624480214@nixpkgs.nixlore.dev>
In-Reply-To: <316647.rc1623412306@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev> <316647.rc1623412306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#discussion_r1624480214
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +in
> +stdenvNoCC.mkDerivation rec {
> +  inherit pname version;
> +
> +  buildInputs = [ protege-build ];

> You were clear, it's just that since the java compiler is different between the platforms, I suspect that the derivations won't get the same hash (which is based on their inputs).

When I wrote it, I was thinking more of `optimise`d binary caches that de-duplicate based on content, and about future content-addressed derivations. This was based on the assumption that `javac`, not being a native compiler, would have produced identical bytecode irrespective of the "real" underlying platform.

> How are you so sure that this protege-build is the same for all platforms?

I performed some experiments, and it turns out that you were right: something creeps into the compiled jars and makes them different for, apparently, no reason. On the bright side, `optimise`d stores can properly detect duplication even with differing directory structures, so all JAR dependencies are correctly hard-linked.

At this point, the only gain from the split derivation would be a reduced dependency set. I don't think it's worth it anymore. I will simplify the derivation and resubmit it shortly.

Thank you!

P. S. It would be very interesting to investigate the sources of impurity in Java bytecode, so that we can aim at reproducible Java programs in the future. I don't know if anyone has ever made some research in that direction, but I find it likely.
