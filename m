From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-06-24
Date: Wed, 03 Jul 2024 12:39:51 +0000
Message-ID: <322145.c2205983022@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145#issuecomment-2205983022
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the version is the same. The archives contain the same files and metadata according to diffoscope but the archive itself is different.

Perhaps we should be using `fetchunzip` instead of re-packing, since the flags we pass to `tar` are clearly not sufficient to ensure deterministic output across versions. (If the source modification actually necessary.)
