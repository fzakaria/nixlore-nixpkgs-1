From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: #242084 follow up to fix defaultText
Date: Tue, 14 Jan 2025 13:51:51 +0000
Message-ID: <373472.c2589976631@nixpkgs.nixlore.dev>
In-Reply-To: <373472@nixpkgs.nixlore.dev>
References: <373472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373472#issuecomment-2589976631
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is worse for no good reason. (Or any reason really, you didn't bother to write down your intention.)

guess `defaultText = lib.literalExpression "$''{config.services.paperless.dataDir}/export"` is needed to properly escape the Nix expression in the documentation/help text. Without it, the string would be interpreted literally rather than as a Nix expression reference.
But the question is, Are there other similar defaultText expressions in the module that should also be updated for consistency?
