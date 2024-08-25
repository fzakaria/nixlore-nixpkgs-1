From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sun, 25 Aug 2024 18:21:12 +0000
Message-ID: <337212.rc1730407350@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1730298524@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1730298524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1730407350
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    description = "CloudWatch Agent enables you to collect and export host-level metrics and logs on instances running Linux or Windows server.";
> +    homepage = "https://github.com/aws/amazon-cloudwatch-agent";
> +    license = lib.licenses.mit;
> +    mainProgram = "amazon-cloudwatch-agent";
> +    platforms = lib.platforms.unix;
> +  };

I think we can work around the lack of systemd journal support by setting the `services.journald.forwardToSyslog` NixOS option ([docs](https://search.nixos.org/options?channel=unstable&show=services.journald.forwardToSyslog))? This should provide plain text log files for systemd units/services that the CloudWatch Agent can handle.

From what I understand, the CloudWatch Agent monitors plain text files specified in the agent configuration JSON file ([docs](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch-Agent-Configuration-File-Details.html). See _CloudWatch agent configuration file: Logs section_).

Since the [systemd journal file](https://systemd.io/JOURNAL_FILE_FORMAT) is a custom binary format, it's not supported by the agent. The journal file can be [exported as text or JSON](https://systemd.io/JOURNAL_EXPORT_FORMATS) but this requires running `journalctl -o export`.

Essentially, the agent will "work out of the box" (i.e. won't crash) but it needs some additional configuration to support uploading systemd unit/service logs.

---

Whether all users want their log collector to upload system service logs feels like a slightly separate question. Some may omit them if they don't find these logs useful or need to reduce the amount of logs collected (e.g. ingestion limits, storage costs).

For example, some apps may use a logging library (e.g. Log4j 2) that can natively write to a file which they point their log collector at (e.g. [Log4j 2 file appender](https://logging.apache.org/log4j/2.x/manual/appenders.html#FileAppender)). This tends to be the case for apps which aren't started as a system service (e.g. brought up with a startup command/script. For applications on EC2, this may be through [CodeDeploy lifecycle hooks](https://docs.aws.amazon.com/codedeploy/latest/userguide/reference-appspec-file-structure-hooks.html)).

---

On a separate note, is your workplace starting up fluent-bit through systemd or a separate startup command/script? I only see a fluentd service in the NixOS options, not fluent-bit (only has the CLI package).
