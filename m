From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 16:05:45 +0000
Message-ID: <383645.c2671950857@nixpkgs.nixlore.dev>
In-Reply-To: <383645@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#issuecomment-2671950857
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but the whole premise of this PR is flawed.

1. Ghostty _absolutely_ supports loading configuration from a config file specified on the command line, see [`--config-file`](https://ghostty.org/docs/config/reference#config-file).
2. Configuring Ghostty from the command line overrides anything that _is_ in a config file, which means that you can't override it later from a config file.
3. Configuring Ghostty to this level should be left to things like Home Manager (which already has a module for configuring Ghostty) or any other solution that manages user-specific settings.
