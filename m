From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Thu, 05 Dec 2024 19:04:10 +0000
Message-ID: <344925.c2521188907@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2521188907
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `readWritePaths` breaks users who use [`TABLESPACE`](https://www.postgresql.org/docs/current/manage-ag-tablespaces.html)

Affected users can fix it by setting `systemd.services.postgresql.serviceConfig.ReadWritePaths = [ "/path/to/tablespace" ]`
