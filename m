From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vtk: 9.2.6 -> 9.4.2
Date: Mon, 05 May 2025 22:46:48 +0000
Message-ID: <385080.c2852548008@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080#issuecomment-2852548008
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the error on Darwin comes from the vendored copy of `libxml2` using `getentropy` without including `<sys/random.h>`. However, trying to unvendor libxml2 seemingly doesn't have any effect even though `-DVTK_MODULE_USE_EXTERNAL_vtklibxml2` is accepted by cmake without producing an unused variable warning.
