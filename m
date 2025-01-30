From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submodule: deprecate the submodule family
Date: Thu, 30 Jan 2025 09:21:39 +0000
Message-ID: <377718.c2623943555@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718#issuecomment-2623943555
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Subconfiguration

We have a naming problem where it's not clear which things are "functions" and which are data

Functions:
- module
- `types.deferredModule`
- `configuration.nix`

Value-like, no parameters:
- the result of `evalModules`
  - `_type = "configuration";`
  - `config`, `options`
- **`submodule`**

Arguably a submodule is not a module but a *configuration*, so I would suggest *subconfiguration* if we were to rename it.

(Also fwiw `evalModules` could be renamed to `applyModules` or even `configure`, but that doesn't seem productive unless we have a real reason to break the `evalModules` interface that isn't `args` and `check`)
