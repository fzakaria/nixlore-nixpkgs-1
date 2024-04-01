From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve the default Firefox installation in Gnome ISO to ease nixos new users.
Date: Mon, 01 Apr 2024 08:21:21 +0000
Message-ID: <300577.c2029374154@nixpkgs.nixlore.dev>
In-Reply-To: <300577@nixpkgs.nixlore.dev>
References: <300577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300577#issuecomment-2029374154
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question isn't about "home-manager", I don't even know what it is yet. It is about the difference between "default installation in NixOS Gnome ISO" and documentation from [nixos.wiki](https://nixos.wiki/wiki/Firefox#Installation).

The question is too reduce confusion for new comers (like me). It tooks me a huge amount time (that most people won't accept to spend) just to have a firefox working with the [Gnome extensions](https://addons.mozilla.org/fr/firefox/addon/gnome-shell-integration/) which is a very basic expectation for someone using Gnome I believe.
As a new comer, I thought the best way to install Firefox is the "by default" one and then I try to make extension working. 

I found some answers in forum and blog (not in the documentation, except something about [the fact it doesn't work](https://nixos.wiki/wiki/Firefox#nativeMessagingHosts_doesn.27t_work)) mentioning to enable things like `nativeMessagingHosts`, `browserpass` etc but even when I found the correct thing to add : 
```
   nativeMessagingHosts.packages = with pkgs; [
     browserpass
   ];
```
it was not working because I needed to add first `programs.firefox.enable = true` and still it was not working because I needed to comment `# firefox` in the "default" installation configuration.nix file : 

```
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.username = {
    isNormalUser = true;
    description = "Username";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  firefox
    #  thunderbird
    ];
  };
```

Only then I could start using my OS the way I wanted with extension I'm used too in other OS with Gnome.

So to have firefox working with basic need for Gnome user after installation of Gnome ISO, not only, I needed to find out what to add : 
```
programs.firefox = {
   enable = true;
   package = pkgs.firefox;
   nativeMessagingHosts.packages = with pkgs; [
     browserpass
   ];
 };
```
but I had to guess I needed to comment what was "by default".

This is anything but newcomer friendly.

So if as you say @alyraffauf both option between 
```
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.username = {
    isNormalUser = true;
    description = "Username";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      firefox
    #  thunderbird
    ];
  };
```
and
```
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.username = {
    isNormalUser = true;
    description = "Username";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };
programs.firefox = {
   enable = true;
   package = pkgs.firefox;
   nativeMessagingHosts.packages = with pkgs; [
     browserpass
   ];
 };
```
are valid options then the "by default" option should be the second one, reducing the learning curve and making it easy for new comers.
Veterans have knowledge and are able to change quickly the default to their configuration needs and can choose to install firefox an other way that the one given by https://nixos.wiki/wiki/Firefox#Installation
