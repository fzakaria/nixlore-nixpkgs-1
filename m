From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi-daemon: add dependency to ensure `/run/avahi-daemon` is created before socket activation
Date: Tue, 17 Jun 2025 19:26:46 +0000
Message-ID: <417635.r2936844186@nixpkgs.nixlore.dev>
In-Reply-To: <417635@nixpkgs.nixlore.dev>
References: <417635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417635#pullrequestreview-2936844186
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR ensures that the /run/avahi-daemon directory is properly created with the correct ownership before avahi-daemon.socket activation.  
- Added an "after" dependency to the avahi-daemon.socket unit to wait for systemd-tmpfiles-setup.service.  
- Updated the systemd.tmpfiles.rules to guarantee proper directory ownership.
