From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: support wrapped applications
Date: Fri, 14 Jun 2024 18:38:03 +0000
Message-ID: <319634.rc1640212418@nixpkgs.nixlore.dev>
In-Reply-To: <319634.rc1639027420@nixpkgs.nixlore.dev>
References: <319634@nixpkgs.nixlore.dev> <319634.rc1639027420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319634#discussion_r1640212418
X-GitHub-Login: JohnRTitor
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

Not all process names end like that, as you can see. 

https://github.com/CachyOS/ananicy-rules/blob/e3638ebb2320202ede9facfc9657cc8af2098a2d/00-default/Services/gvfs.rules

![image](https://github.com/NixOS/nixpkgs/assets/50095635/588edb16-2bf9-4e63-9b15-e8ed8c874948)


I had to manually add these rules to match `.x-` `.x-w`, `.x-wra` and so on.

All wrapped app's processes have `.` in the beginning. 
I think the rules should run on any process `x` and `\.x.*` (regex)
