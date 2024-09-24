From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 19:10:22 +0000
Message-ID: <343205.c2372116423@nixpkgs.nixlore.dev>
In-Reply-To: <343205@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#issuecomment-2372116423
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I understand your frustration.

I was about to switch to running it as container if I weren't for your efforts to make it work. Thanks for sticking to it.

In case somebody else needs a fallback in the future, here is an example to run it as a container.
```
  virtualisation.oci-containers.containers.open-webui = {
    image = " ghcr.io/open-webui/open-webui:main";
    labels = {
      "io.containers.autoupdate" = "registry";
    };
    volumes = [
      "/var/lib/open-webui-container:/app/backend/data:rw"
    ];
    environment = {
      ANONYMIZED_TELEMETRY = "False";
      DO_NOT_TRACK = "True";
      SCARF_NO_ANALYTICS = "True";
      OLLAMA_API_BASE_URL = "http://host.docker.internal:11434";
    };
    ports = [ "8080:8080" ];
  };
```
