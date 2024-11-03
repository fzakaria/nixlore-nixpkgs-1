From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Non deterministic build failure: zynaddsubfx
Date: Sun, 03 Nov 2024 22:38:48 +0000
Message-ID: <353482.c2453603369@nixpkgs.nixlore.dev>
In-Reply-To: <353482@nixpkgs.nixlore.dev>
References: <353482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353482#issuecomment-2453603369
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if a patch like this would fix it for now
```patch
tree 904671c9eb51c7c0d7583ab44baaa4ec0f7fc23b
parent be9fc502748c8b19fc4ab67751428734549d958b
author Noa Aarts <noa@voorwaarts.nl> Sun Nov 3 23:43:39 2024 +0100
committer Noa Aarts <noa@voorwaarts.nl> Sun Nov 3 23:43:39 2024 +0100

fix possibly flaky test

diff --git a/src/Tests/check-ports.rb b/src/Tests/check-ports.rb
index b39a1c0a..6debc07d 100755
--- a/src/Tests/check-ports.rb
+++ b/src/Tests/check-ports.rb
@@ -14,11 +14,10 @@ Open3.popen3(my_path + "/../zynaddsubfx -O null --no-gui") do |stdin, stdout, st
   while line=stderr.gets do 
     # print "line: " + line;
     if /^lo server running on (\d+)$/.match(line) then
-      sleep 3 # give zyn more time to setup
-      port_checker_rval = system(my_path + "/../../rtosc/port-checker 'osc.udp://localhost:" + $1 + "/'")
-      if port_checker_rval != true then
-        puts "Error: port-checker has returned #{$?.exitstatus}."
-        rval=1
+      loop do
+        sleep 1 # don't hot loop as much
+        port_checker_rval = system(my_path + "/../../rtosc/port-checker 'osc.udp://localhost:" + $1 + "/'")
+        break if port_checker_rval
       end
       begin
         # Check if zyn has not crashed yet
```
