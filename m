From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Thu, 22 May 2025 14:06:30 +0000
Message-ID: <409306.c2901364382@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2901364382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for commenting @gravndal - you convinced me. I also read other parts of the code and figured out where `LANGUAGE` is not ignored, and why it is passed to systemd services unlike `environment.variables` and probably also unlike `environment.sessionVariables`. A fix is available at:

- https://github.com/NixOS/nixpkgs/pull/409777
