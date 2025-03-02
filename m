From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Sun, 02 Mar 2025 22:03:53 +0000
Message-ID: <367229.c2692930614@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2692930614
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a fix that does not requires removing the tests. I will rise a PR to fish but can you guys test it too? 
Just add this to the list of patches of fish:
```patch
diff --git i/src/reader.rs w/src/reader.rs
index 2bbb6a25e..c45cd760c 100644
--- i/src/reader.rs
+++ w/src/reader.rs
@@ -691,7 +691,10 @@ fn read_i(parser: &Parser) -> i32 {
         data.clear(EditableLineTag::Commandline);
         data.update_buff_pos(EditableLineTag::Commandline, None);
         // OSC 133 End of command
-        data.screen.write_bytes(b"\x1b]133;C\x07");
+
+        let cmd_url = escape_string(&command, EscapeStringStyle::Url);
+        let osc = format!("\x1b]133;C;cmdline_url={cmd_url}\x07");
+        data.screen.write_bytes(osc.as_bytes());
         event::fire_generic(parser, L!("fish_preexec").to_owned(), vec![command.clone()]);
         let eval_res = reader_run_command(parser, &command);
         signal_clear_cancel();
```
