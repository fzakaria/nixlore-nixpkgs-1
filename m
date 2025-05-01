From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Thu, 01 May 2025 21:01:59 +0000
Message-ID: <399709.c2845770508@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2845770508
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: It should be safe unless you are self-hosting the server application (mostly unsupported and experimental).

The changes could potentially lock out users from their vaults. Fortunately, the local database from the previous version is not being overwritten. Therefore, data loss should not be an issue.

Regarding the possibility of locking out the users from their vaults, the issues seem to be resolved as of now for the majority of the users. It should not happen (but of course, anything is possible, especially in beta software). 

There is now the question of self-hosting the server-side code, and synchronizing with this client application. This is mostly an unofficial and unsupported approach which is highly experimental. This is the case of the issue mentioned above by @autrimpo. The issue is a data loss on the server side (definitely seems like it), not at the client side. Henceforth, updating the client should be generally safe. Updating the server code is where the dangers are. If a user is self-hosting, then yeah, they would be on their own.

Let us hear @autrimpo's opinion too, though. He should be able to correct me if I assumed something wrong about his self-hosting issue.
