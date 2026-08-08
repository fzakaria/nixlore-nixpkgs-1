From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Sat, 08 Aug 2026 07:20:33 +0000
Message-ID: <420575.c5225099573@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5225099573
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole CPE/PURL thing we have is a disaster and the wrong approach. The approach of having these identifiers in meta will ALWAYS have these issues, and more. E.g. we are entirely unable to generate identifiers for fetchers such as cargo or npm. Imo these identifiers never should have been part of meta, instead they should have been a separate package output generated during build time. The argument at the time was to not rebuild packages when changing identifiers, but if we rebuild *anyways* now, that argument is just gone. Doing identifiers as part of a drv output would allow fetchers to get identifiers (including from imported lock files!!) and we'd not be in all this mess.
