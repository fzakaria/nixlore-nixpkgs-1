From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Fri, 24 Apr 2026 20:58:57 +0000
Message-ID: <506343.rc3140258127@nixpkgs.nixlore.dev>
In-Reply-To: <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3140258127
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424205857.JFo-V99FyTtpHOJlea7ZoxuPragQZy2bs6UFhvtA4s8@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> +# Tests contract chaining: a provider that is also a consumer.
> +#
> +# Chain: webapp <- databaseConnection <- fileSecrets
> +#
> +# - `webapp` (consumer): requests a database connection via the
> +#   `databaseConnection` contract and reads `result.connectionString`.

is the `databaseConnection` contract tied to webapp? meaning would `webapp` use the same contract?

Could I for example add this service wiring, next to the wiring up there, on the same machine?
```
anotherWebapp <-[databaseConnection]-- pgProvider <--[fileSecret]-- another-hardcoded-secret
yetanotherWebapp <-[databaseConnection]-- localhostpgProvider
```
