From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add preRunExtraOptions
Date: Fri, 31 May 2024 16:51:35 +0000
Message-ID: <315356.c2142640501@nixpkgs.nixlore.dev>
In-Reply-To: <315356@nixpkgs.nixlore.dev>
References: <315356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315356#issuecomment-2142640501
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are these global options?

In the case of docker: (output trimmed from `docker help`)
```
Global Options:
      --config string      Location of client config files (default "/home/benley/.docker")
  -c, --context string     Name of the context to use to connect to the daemon (overrides DOCKER_HOST env var and default context set
                           with "docker context use")
  -D, --debug              Enable debug mode
  -H, --host list          Daemon socket to connect to
  -l, --log-level string   Set the logging level ("debug", "info", "warn", "error", "fatal") (default "info")
      --tls                Use TLS; implied by --tlsverify
      --tlscacert string   Trust certs signed only by this CA (default "/home/benley/.docker/ca.pem")
      --tlscert string     Path to TLS certificate file (default "/home/benley/.docker/cert.pem")
      --tlskey string      Path to TLS key file (default "/home/benley/.docker/key.pem")
      --tlsverify          Use TLS and verify the remote
  -v, --version            Print version information and quit
```
These only work in the form `docker <globaloptions> run ...`, and cannot be used as `docker run <globaloptions> ...`.  I haven't encountered a need to use any of these, but @tomfitzhenry must have.
