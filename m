From: "primeos-work" <primeos-work@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Mon, 28 Sep 2026 13:49:02 +0000
Message-ID: <418246.rc4122907094@nixpkgs.nixlore.dev>
In-Reply-To: <418246.patch.405ab9dd9f60@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev> <418246.patch.405ab9dd9f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#discussion_r4122907094
X-GitHub-Login: primeos-work
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus_3/package.nix b/pkgs/by-name/ne/nexus_3/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    inherit (nixosTests) nexus;
> +  };
> +
> +  meta = {
> +    description = "Repository manager for binary software components";
> +    homepage = "https://www.sonatype.com/products/sonatype-nexus-oss";
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    license = lib.licenses.epl10;

Btw, just as a quick FYI / heads up since I'm subscribed to this PR: Sonatype discontinued the OSS Edition and switched to a Community Edition (CE) that requires an EULA. Sources:
- https://www.sonatype.com/products/nexus-community-edition-download (https://www.sonatype.com/products/sonatype-nexus-oss redirects there)
- https://www.sonatype.com/dnt/usage/community-edition-eula
- https://www.sonatype.com/blog/sonatype-nexus-repository-community-edition
- https://help.sonatype.com/en/ce-onboarding.html

tl;dr: The CE likely contains proprietary components (e.g., "access to previously Pro-only formats") and the OSS must be built from source, AFAIK: https://github.com/sonatype/nexus-public (which is basically just a public source code dump instead of a real OSS project and building it is a PITA (I tried it twice and gave up after multiple failures - it doesn't seem to be tested as there were test failures, missing components, etc.)).
