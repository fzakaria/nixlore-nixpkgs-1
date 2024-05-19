From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sun, 19 May 2024 18:51:12 +0000
Message-ID: <287236.c2119327722@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2119327722
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This new module unfortunately causes netbird to segfault on start, except when you use the old enable option. This seems to be because `/etc/netbird/config.json` contains correct addresses for management url and admin url, while configurations with other directories will have them default to `null` which causes a segfault because url structs are not expected to be null.
> ...
> **EDIT:** The culprit actually seems to be related to the prestart script. If the config.json file does not exist yet, netbird will usually populate it using the correct values. But if it doesn't exist before running the pre-start script, it will be created containing only a subset of the required values, causing netbird to assume they should be unset or something.

might be caused by merging/lack of https://github.com/netbirdio/netbird/pull/1586 , I'll simply rebase today and try to address your comments tomorrow.
