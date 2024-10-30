From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 1.5.2 -> 3.0.0
Date: Wed, 30 Oct 2024 03:36:38 +0000
Message-ID: <351641.c2445762423@nixpkgs.nixlore.dev>
In-Reply-To: <351641@nixpkgs.nixlore.dev>
References: <351641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351641#issuecomment-2445762423
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I know why it's not working. kew tries to load `libpulse.so.0` / `libasound.so.2` / `libjack.so` dynamically, which obviously doesn't work. I believe this can be fixed with some magic patchelf incantation.

The these packages containing the library **should be** added to `runtimeDependencies`, and add `autoPatchelfHook` to `nativeBuildInputs`
