From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zwave-js-ui: SystemCallFilter too restrictive
Date: Thu, 06 Feb 2025 22:27:15 +0000
Message-ID: <379850.c2641263782@nixpkgs.nixlore.dev>
In-Reply-To: <379850@nixpkgs.nixlore.dev>
References: <379850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379850#issuecomment-2641263782
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay code blocks ftw, try setting the SystemCallFilter to this and see if it works correctly:
`lib.mkForce [ "@system-service @pkey" "~@privileged @resources" "@chown"]`
