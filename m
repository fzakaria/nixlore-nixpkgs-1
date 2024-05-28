From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Tue, 28 May 2024 08:06:28 +0000
Message-ID: <314893.c2134592488@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#issuecomment-2134592488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, pname collisions are counted for each shell version. But `gnomeExtensions` has the extensions for the last three shell version (44, 45, 46), so there are missing collisions.
> e.g. `openweather-extension@penguin-teal.github.io` supports 45~ while `openweather-extension@jenslody.de` supports ~44

Sounds good, we probably do not want the extensions to switch willy-nilly between versions – there is no guarantee that the extension is not something completely different.

> These are extensions that were previously renamed due to collisions, but don't need to be renamed now. Should we keep them changed?

The best practice for renames is adding an alias first and then replacing it with a `throw` in the next cycle (see the aliases section in `default.nix`).

---

Also be aware that the extensions are unmaintained at the moment. If you are interested in them, might be a good idea to add yourself.
