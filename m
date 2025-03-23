From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra: libexec executables are unwrapped
Date: Sun, 23 Mar 2025 13:46:46 +0000
Message-ID: <383658.c2746221724@nixpkgs.nixlore.dev>
In-Reply-To: <383658@nixpkgs.nixlore.dev>
References: <383658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383658#issuecomment-2746221724
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might also cause auth option to not work:

```
Mar 23 21:29:03 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:03,862 Authentication required by PAM authenticator module
Mar 23 21:29:03 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:03,862  sending challenge using 'xor' digest over tcp connection
Mar 23 21:29:19 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:19,780 1 packets received (3.9K bytes)
Mar 23 21:29:19 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:19,780 2 packets sent (169 bytes)
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,502 Authentication required by PAM authenticator module
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,503  sending challenge using 'xor' digest over tcp connection
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,517 Error: PAM authentication check failed:
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,517  No module named 'xpra.server.pam'
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,517 Warning: authentication failed
Mar 23 21:29:26 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:26,517  PAM: authentication failed
Mar 23 21:29:27 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:27,532 Disconnecting client 127.0.0.1:54506:
Mar 23 21:29:27 nas pico-remote-play-assistant-start[173231]: 2025-03-23 21:29:27,532  authentication failed
```
