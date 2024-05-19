From: "guskovd" <guskovd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixStatic: build with `withAWS` option
Date: Sun, 19 May 2024 11:19:34 +0000
Message-ID: <307675.c2119198572@nixpkgs.nixlore.dev>
In-Reply-To: <307675@nixpkgs.nixlore.dev>
References: <307675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307675#issuecomment-2119198572
X-GitHub-Login: guskovd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming the parameter is set that way for a reason. You should be able to do something like this:
>
> ```nix
> # default.nix
> pkgs.nixStatic.override { withAWS = true; }
> ```
Thanks for the answer.

But if you do this, build breaks with errors like:
```bash
(.text+0x2e1): undefined reference to `aws_channel_slot_upstream_message_overhead'
/nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: /nix/store/fh84xs2cq9ss5xwrly1dim6w6xwpsr71-aws-crt-cpp-static-x86_64-unknown-linux-musl-0.20.3/lib/libaws-crt-cpp.a(ChannelHandler.cpp.o): in function `Aws::Crt::Io::ChannelHandler::ScheduleTask(std::function<void (Aws::Crt::Io::TaskStatus)>&&)':
(.text+0x549): undefined reference to `aws_channel_schedule_task_now'
```
[full.log](https://github.com/NixOS/nixpkgs/files/15369119/full.log)
