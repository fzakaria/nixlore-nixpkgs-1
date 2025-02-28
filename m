From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Feb 2025 12:26:25 +0000
Message-ID: <287923.c2690522033@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690522033
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one ensure that qBittorrent performs the proper migrations when `migrationVersion` is set declaratively and the upstream `migrationVersion` changes? And how does one ensure that this migration only happens once, and not at every launch as @06kellyjac mentioned?

Good questions. If the upstream `migrationVersion` changes and the declarative `migrationVersion` does not, qBittorrent should perform the proper migrations. However, it will do so every time the service starts, until the `migrationVersion` is aligned with upstream. The same happens if `migrationVersion` is not set in the declarative config.

If we want to ensure that the migration only happens once I think we need the following functionality:
- It should be possible to set **part** of the config declaratively and set part of the config interactively or by qBittorrent.

To achieve this I believe we need to have a way to merge an existing config with a declarative config. This would involve serializing an existing config, which I have an initial implementation for. At the moment the situation is not like that. Possible consequences are:
- Unnecessary config checks/migration are done if `migrationVersion` is not set
- Unnecessary config checks/migration are done if `migrationVersion` does not align with upstream
