From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Thu, 28 Nov 2024 20:04:28 +0000
Message-ID: <357647.c2506710437@nixpkgs.nixlore.dev>
In-Reply-To: <357647@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#issuecomment-2506710437
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of solving my issue with this PR https://github.com/NixOS/nixpkgs/pull/359571, it is inconsistent that the `fqdnOrHostName` function returns well the empty `hostName` when the `domain` is null, yet fails when the `domain` is defined.

It should either:

- If the `hostName` is empty, return an empty `hostName` regardless of the domain.

or


- If the `hostName` is empty, always fail with an error, regardless of the `domain`, since it cannot compose a valid FQDN or a valid hostname.
