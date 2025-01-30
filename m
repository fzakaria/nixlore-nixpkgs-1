From: "chaos95" <chaos95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-shell: Fix tests on darwin
Date: Thu, 30 Jan 2025 04:43:51 +0000
Message-ID: <377874.c2623507694@nixpkgs.nixlore.dev>
In-Reply-To: <377874@nixpkgs.nixlore.dev>
References: <377874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377874#issuecomment-2623507694
X-GitHub-Login: chaos95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like poetry still depends on shellingham, but doesn't invoke `detect_shell` during its tests. As such it should be safe to remove `darwin.ps` from nativeCheckInputs.
