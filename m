From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: support wrapped applications
Date: Sun, 16 Jun 2024 13:22:54 +0000
Message-ID: <319634.rc1641861361@nixpkgs.nixlore.dev>
In-Reply-To: <319634.rc1639027420@nixpkgs.nixlore.dev>
References: <319634@nixpkgs.nixlore.dev> <319634.rc1639027420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319634#discussion_r1641861361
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

Never mind, it looks like `ps` is doing something funky. If you check the [nixpkgs makeWrapper implementation](https://github.com/NixOS/nixpkgs/blob/683aa7c4e385509ca651d49eeb35e58c7a1baad6/pkgs/build-support/setup-hooks/make-wrapper.sh#L219), you can see that wrapers always start with a `.` and end with `-wrapped`. You can also confirm this by check the store paths for programs, eg.: `ls -a $(dirname $(realpath $(which firefox)))`. And fortunately the process names in ananicy-cpp are also correct, which I confirmed by logging:

![tmp ElXKWq8NkR](https://github.com/NixOS/nixpkgs/assets/55629891/700de37c-b316-44cd-bea6-b7b9e4b44506)

(The right side is `ps`, the left side is a log line from ananicy-cpp)
