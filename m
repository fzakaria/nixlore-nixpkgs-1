From: "wochap" <wochap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Mon, 22 Jan 2024 20:22:28 +0000
Message-ID: <275448.c1904743987@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#issuecomment-1904743987
X-GitHub-Login: wochap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just used your branch, and I noticed two things:

1. The services.ollama-webui.port doesn't work as expected. This is because the http-server within your script wrapper does not receive the arguments (--port). To fix this, add "\$@" at the end of http-server within the script wrapper. For e.g.: https://github.com/wochap/nix-config/blob/dev/packages/ollama-webui.nix#L33

2. By default, http-server does not handle Single Page Applications well. If you try to access http://localhost:8080/c/<chat_id> and refresh, it will result in an error. A workaround is to add --proxy http://${host}:${port}? to http-server, more info https://github.com/http-party/http-server?tab=readme-ov-file#catch-all-redirect. However, it would be ideal to use vite --preview --outDir <path_to_ollama_webui_dist_folder>.

Thanks for creating this PR!
