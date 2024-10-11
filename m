From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Fri, 11 Oct 2024 07:40:22 +0000
Message-ID: <334557.c2406739351@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2406739351
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one solution to that problem is to run the service on a timer that triggers a second after boot (if it already is not boot critical).

The service definition does not specify a `WantedBy`, as Renovate is supposed to be run using a timer, usually.

@SuperSandro2000's issue is probably that during system activation `renovate.service` was modified which then triggered a restart as the service was probably already running (or rather `activating`).

While this issue should be *rare* (except for when sysadmins set up Renovate for the first time) it can definitely happen if your deployment time tends to overlap with Renovate's timer.
