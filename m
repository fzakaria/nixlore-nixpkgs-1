From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ollama: only sometimes running on GPU
Date: Fri, 14 Jun 2024 08:07:15 +0000
Message-ID: <319303.c2167484568@nixpkgs.nixlore.dev>
In-Reply-To: <319303@nixpkgs.nixlore.dev>
References: <319303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319303#issuecomment-2167484568
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? In this issue description you mention the behavior changing after rebooting the machine and after putting it to sleep, which seems to agree with what is mentioned by [ollama's documentation](https://github.com/ollama/ollama/blob/main/docs/gpu.md#laptop-suspend-resume).

> On linux, _after a suspend/resume cycle_, sometimes Ollama will fail to discover your NVIDIA GPU, and fallback to running on the CPU. 

According to it's documentation, `powerManagement.powerUpCommands` also runs "when it resumes from suspend or hibernation". It seems to be the best place I can find to reload the kernel module.
