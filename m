From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folks: disable checks
Date: Sun, 14 Jan 2024 14:32:24 +0000
Message-ID: <280909.c1890969098@nixpkgs.nixlore.dev>
In-Reply-To: <280909@nixpkgs.nixlore.dev>
References: <280909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280909#issuecomment-1890969098
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did no one test that the package actually builds with this change? `doCheck = false` removes the `nativeCheckInputs`, which causes the package to fail during configure with

```
Program python3 (dbusmock) found: NO

meson.build:117:28: ERROR: python3 not found
```
