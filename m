From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvnd: fix build with graalvm-ce 24
Date: Tue, 20 May 2025 16:14:30 +0000
Message-ID: <407817.c2895075022@nixpkgs.nixlore.dev>
In-Reply-To: <407817@nixpkgs.nixlore.dev>
References: <407817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407817#issuecomment-2895075022
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, thanks for taking the time to work on this. I've been looking at the same thing, and I want to throw another solution into the ring.

I see two issues with this fix:
- It will prevent later automatic updates of `mvnd`, since this patch can only be applied to the current revision.
- Once GraalVM-CE is inevitably updated to 25, the `mvnd` package will almost certainly break again. See #393210, which broke `mvnd` as reported by Hydra.

If you check the [GraalVM CE releases](https://github.com/graalvm/graalvm-ce-builds/releases), it appears that they do not maintain older major versions once a new major version is released. So I guess what is being done here with GraalVM-CE in nixpkgs is fine? I'm not sure.

However, there is an _Oracle_ GraalVM available with version 17. So this line also fixes the broken `mvnd` package without the downsides above:
```
mvnJdk = graalvmPackages.graalvm-oracle_17;
```

@bennyandresen @hlolli @glittershark @ericdallo Sorry to just ping you like this. You're listed as maintainers for GraalVM.
Would this be the correct approach? Use an Oracle GraalVM to pin a major version? Or should there older major versions for CE, ideally?
