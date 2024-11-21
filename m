From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Thu, 21 Nov 2024 11:23:57 +0000
Message-ID: <356289.c2490854348@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2490854348
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @griffi-gh @cooparo @ob7 @NemoSomnium @Guccel @Anifyuli @doolphin @sjcp7 for being involved in https://github.com/NixOS/nixpkgs/issues/291445.

You can test this PR with this command, as usual you may need to download the packet tracer deb file and rename it to what you see in the error message:
```
NIXPKGS_EXPORT_ALLOW_UNFREE=1 nix run github:gepbird/nixpkgs/packet-tracer-fix-script-modules#ciscoPacketTracer8 --impure --extra-experimental-features nix-command --extra-experimental-features flakes
```

The "Required Script Modules do not appear to be running. Please reinstall Cisco Packet Tracer." and the "Unable to deserialize." message boxes should be gone, and you should be able to see the script modules loaded. IoT devices also seem to work.
