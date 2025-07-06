From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sun, 06 Jul 2025 02:38:16 +0000
Message-ID: <420680.c3040597118@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3040597118
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see
> 
> ```
> $ cat result/share/bash-completion/completions/avalanche.bash
> 
> �[K�[0;31mfailure initializing metrics default: open /homeless-shelter/.avalanche-cli/config.json: no such file or directory�[0;0m
> 
> �[K�[0;31mfailure initializing metrics id: open /homeless-shelter/.avalanche-cli/config.json: no such file or directory�[0;0m
> 
> �[KError: failed doing request to https://api.github.com/repos/ava-labs/avalanche-cli/releases/latest: Get "https://api.github.com/repos/ava-labs/avalanche-cli/releases/latest": dial tcp: lookup api.github.com on [::1]:53: read udp [::1]:60117->[::1]:53: read: connection refused
> ```

Fixed. Please, give it a look

The package does some request that are trigger when calling the binary:
- One to check for update, which we can be disabled with a flag
- Another one to check "Min Version". I made a patch to avoid throwing an error for min version when using completion.
