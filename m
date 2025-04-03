From: "MoshPitCodes" <MoshPitCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Report: Error in `maple-mono` Package in Nixpkgs
Date: Thu, 03 Apr 2025 14:09:52 +0000
Message-ID: <392297.c2775924141@nixpkgs.nixlore.dev>
In-Reply-To: <392297@nixpkgs.nixlore.dev>
References: <392297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392297#issuecomment-2775924141
X-GitHub-Login: MoshPitCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As promised, here's what I was able to find to get the font working for me again.

### **General**
First of all, I can confirm that the font is using the suggested namespace pattern above. For reference of what the abbreviated terms in the naming scheme stand for, please refer to this: https://github.com/subframe7536/maple-font#naming-faq

I was unable to find any official documentation on the change of the font is now "packaged".

### **Home Manager**
I have a fully flaked setup base on NixOS 25.05 with the `6.13.7-zen1` kernel packages. My GTK configuration that made me aware of this problem looked like this prior to any changes.
```nix
home.packages = with pkgs; [
    # other fonts above
    # Maple Mono
    maple-mono
  ];
```
I do not remember if I changed something about my `flake.lock` or if it happened after a channel update. However, I came across a similar error message when trying to build the configuration with `nixos-rebuild switch`one day.
```nix
      - In `/nix/store/rylbwfijn3hlys53yq6gai3rvsdq4rff-source/nix/home/packages.nix':
           {
             CN = <derivation MapleMono-CN-7.0>;
             CN-unhinted = <derivation MapleMono-CN-unhinted-7.0>;
             NF = <derivation MapleMono-NF-7.0>;
             NF-CN = <derivation MapleMono-NF-CN-7.0>;
           }
```
I then tried to apply the suggested naming format above and did the following:
```nix
home.packages = with pkgs; [
    maple-mono
    maple-mono.CN
    maple-mono.CN-unhinted
    maple-mono.NF
    maple-mono.NF-CN
  ];
```
Which at first, was confusing to me because I thought I had all the right things in place. To rule out any errors, I pivoted to a different approach as shown below:
```nix
home.packages = with pkgs; [
    #maple-mono
    #maple-mono.CN
    #maple-mono.CN-unhinted
    #maple-mono.NF
    #maple-mono.NF-CN
  ] ++ (lib.attrValues pkgs.maple-mono); 
```
This was a more maintainable approach, at least in my head. Turns out, this results in the same error as shown above.

### **Key Takeaway**
No matter which or how many of the fonts variants listed you would like to install, it is mandatory to **NOT** include `pkgs.maple-mono` at all. This only occurred to me after troubleshooting for far too long. And when I came back to this page to double check the information, I noticed that it is mentioned in @zendo 's comment [here](https://github.com/NixOS/nixpkgs/issues/392297#issuecomment-2746139334) **at the very bottom** and is the important part. That just went over my head entirely and I hope this is helpful to anyone coming across this at a later date.

My working config now looks like this:
```nix
home.packages = with pkgs; [
    maple-mono.variable
    maple-mono.truetype
    maple-mono.NF
    maple-mono.NF-CN
  ];
```
I did have to change the actual font name for several applications though, i.e. for ghostty, hyprlock etc. Prior to the change, I was able to use things like:
```nix
# Example 1
gtk = {
    enable = true;
    font = {
      name = "Maple Mono";
      size = 12;
    };
}:
```
```nix
# Example 2
programs.kitty = {
    enable = true;
    extraConfig = ''
      font_features MapleMono-Regular +ss01 +ss02 +ss04
      font_features MapleMono-Bold +ss01 +ss02 +ss04
      font_features MapleMono-Italic +ss01 +ss02 +ss04
      font_features MapleMono-Light +ss01 +ss02 +ss04
    '';
};
```
```nix
# Example 3
xdg.configFile."rofi/config.rasi".text = ''
    configuration{
      font: "Maple Mono Bold 16";
    }
```
What seems to be working are the following variants.
```nix
# Example 1
gtk = {
    enable = true;
    font = {
      name = "Maple Mono NF";
      size = 12;
    };
}:
```
```nix
# Example 2
programs.kitty = {
    enable = true;
    extraConfig = ''
      font_features MapleMonoNF-Regular +ss01 +ss02 +ss04
      font_features MapleMonoNF-Bold +ss01 +ss02 +ss04
      font_features MapleMonoNF-Italic +ss01 +ss02 +ss04
      font_features MapleMonoNF-Light +ss01 +ss02 +ss04
    '';
};
```
```nix
# Example 3
xdg.configFile."rofi/config.rasi".text = ''
    configuration{
      font: "Maple Mono NF Bold 16";
    }
```
