From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Sun, 04 Feb 2024 22:00:12 +0000
Message-ID: <286172.c1925939279@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1925939279
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is as follows:
  - Nix basically supports only base 10 integers and strings.
  - Synapse uses pyyaml to read the config.
  - pyyaml only supports YAML 1.1, where octal numbers need to be specified with leading zeros.
  - Python's `os.chmod` only supports integers, but respects different representations, like `0o660`
  - I don't think there is a way to represent an int in Nix, that has leading zeros.
  - I don't understand how coercing the type can save us here

I see two possible solutions:
- Hardcode the option in its decimal form
- Write a function that converts octal to decimal
