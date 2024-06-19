From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: support wrapped applications
Date: Wed, 19 Jun 2024 14:15:41 +0000
Message-ID: <319634.rc1646288348@nixpkgs.nixlore.dev>
In-Reply-To: <319634.rc1646273515@nixpkgs.nixlore.dev>
References: <319634@nixpkgs.nixlore.dev> <319634.rc1646273515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319634#discussion_r1646288348
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/match-wrappers.patch b/pkgs/by-name/an/ananicy-cpp/match-wrappers.patch
> @@ -0,0 +1,16 @@
> [...]
> +   while (!stop_token.stop_requested()) {
> +     while ((proc = process_queue->poll(500ms)).has_value()) {
> +       const auto &p = proc.value();
> +-      const auto &rule = rules->get_rule(p.name);
> ++      auto name = p.name;
> ++      if (name.starts_with('.') && name.ends_with("-wrapped"))
> ++        name = name.substr(1, name.find_last_of('-') - 1);
> ++      const auto &rule = rules->get_rule(name);

I think `.` at the beginning should be removed, because the rules don't necessarily conform to `.process-wrapped` but rather `process`.
