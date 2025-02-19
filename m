From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-{indicator-location,location-service}: init
Date: Wed, 19 Feb 2025 22:32:19 +0000
Message-ID: <383205.c2669910538@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205#issuecomment-2669910538
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has more-or-less hit a dead-end AFAICT.

- `LicenseBasePath` on `com.lomiri.location.providers.here.AccountsService` should be exposed by Lomiri itself AFAICT, but it's not being registered (anymore?):
  - https://gitlab.com/ubports/development/core/lomiri/-/blob/9adb23aac6ae6acd8ba015f894ff506e4b6a8694/plugins/AccountsService/AccountsService.cpp#L47
    (notice that there is no `register*` call for this define further down)
- `lomiri-location-service-trust-stored` user service would provide `com.lomiri.trust.store.LomiriLocationService`, but `trust-store` cannot interface with Mir 2.x yet, so it just crashes instantly:
  - https://gitlab.com/ubports/development/core/trust-store/-/issues/2
  - https://gitlab.com/ubports/development/core/trust-store/-/blob/af2a997815d8137e2b1238821ac37a3090ba6238/src/core/trust/mir/not_supported.cpp#L25

Will leave this up as a draft, maybe the situation changes eventually.
