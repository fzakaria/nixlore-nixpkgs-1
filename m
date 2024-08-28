From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6packages.qtwayland: Update wayland.xml to version 1.23.0
Date: Wed, 28 Aug 2024 18:33:06 +0000
Message-ID: <337913.c2316010774@nixpkgs.nixlore.dev>
In-Reply-To: <337913@nixpkgs.nixlore.dev>
References: <337913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337913#issuecomment-2316010774
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I think the issue here actually is: if the compositor is built with the vendored 1.22 header, and the client is built with 1.23, the client attempts to speak a new version of the protocol to the server, and then dies because the server doesn't understand it.
