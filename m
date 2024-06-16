From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: support wrapped applications
Date: Sun, 16 Jun 2024 12:18:31 +0000
Message-ID: <319634.rc1641826055@nixpkgs.nixlore.dev>
In-Reply-To: <319634.rc1639027420@nixpkgs.nixlore.dev>
References: <319634@nixpkgs.nixlore.dev> <319634.rc1639027420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319634#discussion_r1641826055
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/match-wrappers.patch b/pkgs/by-name/an/ananicy-cpp/match-wrappers.patch
> @@ -0,0 +1,24 @@
> [...]
> +@@ -29,7 +30,10 @@ void Worker::work(const std::stop_token &stop_token) {
> +   while (!stop_token.stop_requested()) {
> +     while ((proc = process_queue->poll(500ms)).has_value()) {
> +       const auto &p = proc.value();
> +-      const auto &rule = rules->get_rule(p.name);
> ++      auto name = p.name;
> ++      if (utils::regex::is_str_matching_regex(name, "^\\..+-wrap(p(ed?)?)?$"))
> ++        name = name.substr(1, name.find_last_of('-') - 1);

Looks like they are, in which case I'll try to come up with a better way of stripping the extra characters. I'm not sure how yet, so ideas are welcome.
