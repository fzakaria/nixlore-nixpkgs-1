From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 13 Oct 2024 12:49:39 +0000
Message-ID: <346886.c2408967692@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2408967692
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, these ensure clauses are in `ExecStartPost`, so invoked _after_ postgresql notified systemd that its ready even though it's only available for read-only connections.

First, we should discuss what the expected behavior is. Just waiting in ExecStartPost is perhaps not ideal since the post-hook must be finished before services in the same transaction with after dependency on postgresql get started and I think this also has a timeout?

cc @wolfgangwalther for opinions.
