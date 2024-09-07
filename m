From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Sat, 07 Sep 2024 07:29:51 +0000
Message-ID: <328890.c2335103354@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2335103354
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated the PR draft, doing some cleanup and incorporating points from several discussions with @n8henrie (in particular [this comment](https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2334084166) in the related PR #339594 that uses an alternative approach to fix the same issue).

The wrapper is now only used for `pkgs.espanso-wayland`. Moreover, by default it automatically overlays `pkgs.espanso-wayland` with a capability-enabled version. As described in the updated PR explanation, this must be done via an overlay this the capability-enabled espanso-wayland package depends on the system configuration (`security.wrapperDir`).
