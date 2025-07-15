From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: init at 0.11.3
Date: Tue, 15 Jul 2025 19:24:06 +0000
Message-ID: <405945.c3075190672@nixpkgs.nixlore.dev>
In-Reply-To: <405945@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945#issuecomment-3075190672
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding docker to the path would not really solve the issue as docker needs a daemon to be running.

With podman adding the binary to the path would be enough. That said can we simplify this the following way:

- Remove the `withDocker` option, if somebody want's to run with docker one can setup docker and than manually set ` RAMALAMA_CONTAINER_ENGINE=docker`. This asumes there is no build time dependency to it.
- Add podman to the path of the ramalama wrapper
- (Optional) We can keep the `withPodman` option to allow users to completely disable podman if they used docker

@booxter @Aleksanaa Does this make sense?
