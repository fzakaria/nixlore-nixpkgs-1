From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 19:43:59 +0000
Message-ID: <355785.c2479803962@nixpkgs.nixlore.dev>
In-Reply-To: <355785@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#issuecomment-2479803962
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just force-pushed here with your patch, thanks!!

I tested and everything seems to be working as expected

> The patch just makes the application respect `CACHE_DIRECTORY` but still falls back to `tmp`. So you could upstream it if you want.

Cool! I've made an [upstream PR](https://gitlab.com/porn-vault/porn-vault/-/merge_requests/40) with that then, thanks!! :D 



> ```diff
> +      --set-default IZZY_PATH "${lib.getExe izzy}" \
> ```

Ohhh, I did not know that was already a thing in PV, cool!

> ```diff
> +      --chdir "$out/share/porn-vault" \
> ```

Oh, it's cool that that's a thing!

> ```diff
> +    substituteInPlace server/binaries/izzy.ts \
> +      --replace-fail 'chmodSync(izzyPath, "111");' ""
> ```

Cleaver
