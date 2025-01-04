From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frigate: cannot create exports
Date: Sat, 04 Jan 2025 00:29:32 +0000
Message-ID: <370349.c2569962717@nixpkgs.nixlore.dev>
In-Reply-To: <370349@nixpkgs.nixlore.dev>
References: <370349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370349#issuecomment-2569962717
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,
i just took a deep look at the Frigate source and our pkg/module. This is indeed a "problem" from our NixOS setup.

In their original Docker setup they let the nginx listen on port 5000 and 5001. 5001 is used only for external (read: from outside the container) requests, and 5001 is only used internally. And because they trust this, the [authentication is disabled](https://github.com/blakeblackshear/frigate/blob/e7ad38d8274ceb99b4f4412c1c4d6a858065d895/frigate/api/auth.py#L197) for all requests received on port 5000.
Our nginx only listens on 5001, therefore the requests don't work.

I just just added a additional listen directiveon the module, which works even when using the frigate and I can call the API without authentication and create exports 🥳 

![2025-01-04T01:14:35,318056999+01:00](https://github.com/user-attachments/assets/21a0e534-f69e-491e-a24f-354db8eb7065)
