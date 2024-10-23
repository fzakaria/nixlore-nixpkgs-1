From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.primp: init at 0.6.4
Date: Wed, 23 Oct 2024 02:53:47 +0000
Message-ID: <349614.c2430721268@nixpkgs.nixlore.dev>
In-Reply-To: <349614@nixpkgs.nixlore.dev>
References: <349614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349614#issuecomment-2430721268
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `xcrun` as a `nativeBuildInput`. The ofborg failures appears to be due to trying to invoke `xcrun` when building the boring-sys crate.

https://github.com/cloudflare/boring/blob/3044e9ba98fcbac852cb9df9ee699d8d6b9ae1fb/boring-sys/build/main.rs#L421-L424

However, the build failure reported in https://github.com/NixOS/nixpkgs/issues/349432 is on staging-next. If you can target staging-next, the Darwin stdenv includes `xcrun` and a full SDK. You can delete the Darwin-specific `buildInputs` in that case.
